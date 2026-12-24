// Assignment 1: Counter Application
const counterValue = document.getElementById("counterValue");

if (counterValue) {
  let count = 0;

  function updateCounter() {
    counterValue.textContent = count;
    counterValue.classList.remove("positive", "negative", "zero");

    if (count > 0) {
      counterValue.classList.add("positive");
    } else if (count < 0) {
      counterValue.classList.add("negative");
    } else {
      counterValue.classList.add("zero");
    }
  }

  document.getElementById("incrementBtn").addEventListener("click", function () {
    count++;
    updateCounter();
  });

  document.getElementById("decrementBtn").addEventListener("click", function () {
    count--;
    updateCounter();
  });

  document.getElementById("resetBtn").addEventListener("click", function () {
    count = 0;
    updateCounter();
  });
}

// Assignment 2: To-Do List Application
const taskForm = document.getElementById("taskForm");

if (taskForm) {
  const taskInput = document.getElementById("taskInput");
  const taskList = document.getElementById("taskList");
  const totalTasks = document.getElementById("totalTasks");
  const completedTasks = document.getElementById("completedTasks");
  const errorMessage = document.getElementById("errorMessage");

  function updateTaskCounts() {
    const tasks = taskList.querySelectorAll(".task-item");
    const completed = taskList.querySelectorAll(".task-item input[type='checkbox']:checked");
    totalTasks.textContent = tasks.length;
    completedTasks.textContent = completed.length;
  }

  function showEmptyMessage() {
    const existingMessage = taskList.querySelector(".empty-message");
    if (taskList.querySelectorAll(".task-item").length === 0) {
      if (!existingMessage) {
        const message = document.createElement("li");
        message.className = "empty-message";
        message.textContent = "No tasks added yet. Add your first task!";
        taskList.appendChild(message);
      }
    } else if (existingMessage) {
      existingMessage.remove();
    }
  }

  function addTask(taskName) {
    const item = document.createElement("li");
    item.className = "task-item";

    const checkbox = document.createElement("input");
    checkbox.type = "checkbox";
    checkbox.setAttribute("aria-label", "Mark task as completed");

    const text = document.createElement("span");
    text.className = "task-text";
    text.textContent = taskName;

    const deleteButton = document.createElement("button");
    deleteButton.type = "button";
    deleteButton.className = "delete-btn";
    deleteButton.textContent = "Delete";
    deleteButton.setAttribute("aria-label", "Delete " + taskName);

    checkbox.addEventListener("change", function () {
      item.classList.toggle("completed", checkbox.checked);
      updateTaskCounts();
    });

    deleteButton.addEventListener("click", function () {
      item.remove();
      updateTaskCounts();
      showEmptyMessage();
    });

    item.append(checkbox, text, deleteButton);
    taskList.appendChild(item);
    updateTaskCounts();
    showEmptyMessage();
  }

  taskForm.addEventListener("submit", function (event) {
    event.preventDefault();
    const taskName = taskInput.value.trim();

    if (taskName === "") {
      errorMessage.textContent = "Please enter a task before adding.";
      taskInput.focus();
      return;
    }

    errorMessage.textContent = "";
    addTask(taskName);
    taskInput.value = "";
    taskInput.focus();
  });

  showEmptyMessage();
  updateTaskCounts();
}

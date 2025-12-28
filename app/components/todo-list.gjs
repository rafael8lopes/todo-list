import Todo from 'todo-list/components/todo';
import TodoAdd from 'todo-list/components/todo-add';
import Component from '@glimmer/component';
import { tracked } from '@glimmer/tracking';

export default class TodoListComponent extends Component {

  @tracked todoList = []

  addTodo = (value) => {
    if (!value) return
  
    this.todoList = [...this.todoList, {id: this.todoList.length, value}]
    this.text = ''
  }

  removeTodo = (index) => {
    this.todoList = this.todoList.filter(todo => todo.id !== index);
  }

  <template>
    <div class="todo-list">
      <h3 class="todo-list__title">TO-DO List</h3>

      <TodoAdd @addTodo={{this.addTodo}}/>

      {{#each this.todoList as |todo|}}
        <Todo @id={{todo.id}} @value={{todo.value}} @removeTodo={{this.removeTodo}}/>
      {{/each}}
    </div>
  </template>

}
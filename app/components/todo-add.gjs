import { on } from '@ember/modifier'
import { tracked } from '@glimmer/tracking';
import Component from '@glimmer/component';

export default class TodoAddComponent extends Component {

@tracked text = '';

updateText = (event) => {
  this.text = event.target.value;
}

onAddtodo = () => {
  this.args.addTodo(this.text)
  this.text = ''
}

<template>
  <div class="todo-add">
    <input
      class="todo-add__input"
      type="text"
      value={{this.text}}
      {{on "input" this.updateText}}
    />

    <button
      class="todo-add__button"
      type="button"
      {{on "click" this.onAddtodo}}
    >
      Add
    </button>
  </div>
</template>
}

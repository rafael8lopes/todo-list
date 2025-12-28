import { pageTitle } from 'ember-page-title';
import TodoList from 'todo-list/components/todo-list';

<template>
  {{pageTitle "TodoList"}}

  <div class="application">
    <TodoList />
  </div>
</template>

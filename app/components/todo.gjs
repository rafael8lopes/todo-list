import { on } from '@ember/modifier'
import { fn } from '@ember/helper';

<template>
  <div class="todo">
    <span>{{@value}}</span>
    <button type="button" {{on "click" (fn @removeTodo @id)}}>X</button>
  </div>
</template>
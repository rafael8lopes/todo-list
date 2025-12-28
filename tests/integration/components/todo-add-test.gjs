import { module, test } from 'qunit';
import { setupRenderingTest } from 'todo-list/tests/helpers';
import { render } from '@ember/test-helpers';
import TodoAdd from 'todo-list/components/todo-add';

module('Integration | Component | todo-add', function (hooks) {
  setupRenderingTest(hooks);

  test('it renders', async function (assert) {
    // Updating values is achieved using autotracking, just like in app code. For example:
    // class State { @tracked myProperty = 0; }; const state = new State();
    // and update using state.myProperty = 1; await rerender();
    // Handle any actions with function myAction(val) { ... };

    await render(<template><TodoAdd /></template>);

    assert.dom().hasText('');

    // Template block usage:
    await render(<template>
      <TodoAdd>
        template block text
      </TodoAdd>
    </template>);

    assert.dom().hasText('template block text');
  });
});

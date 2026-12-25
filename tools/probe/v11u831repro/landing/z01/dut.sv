// two classes that reach each other, held by a parameterized box that a
// module's object carries; another module reads the box through the
// hierarchy in a continuous context and in a task argument
typedef class pong;
class ping;
  int id;
  pong peer;
endclass
class pong;
  ping back;
  logic [3:0] tag;
endclass
class box #(type T = int, int N = 2);
  T item;
  ping first;
  function int count(); return N; endfunction
endclass
class holder;
  box #(logic [7:0], 4) b;
  box #(pong) q;
endclass
module leaf;
  holder h;
  initial h = new;
endmodule
module top(output int o);
  leaf u();
  task automatic show(input box #(pong) x); $display("%0d", x.count()); endtask
  initial begin
    show(u.h.q);
    o = u.h.b.count();
  end
endmodule

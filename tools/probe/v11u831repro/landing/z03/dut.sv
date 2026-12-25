// the control: parameterized classes without a cycle, read through the
// hierarchy the same ways
class item;
  int v;
  logic [3:0] tag;
endclass
class box #(type T = int, int N = 2);
  T payload;
  item it;
  function int count(); return N; endfunction
endclass
class holder;
  box #(logic [7:0], 4) b;
  box #(item) q;
endclass
module leaf;
  holder h;
  initial h = new;
endmodule
module top(output int o);
  leaf u();
  task automatic show(input box #(item) x); $display("%0d", x.count()); endtask
  initial begin
    show(u.h.q);
    o = u.h.b.count();
  end
endmodule

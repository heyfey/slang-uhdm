package up;
  typedef logic signed [63:0] it_t;
  typedef bit [7:0] bt_t;
  class res #(type T = int, type U = int);
  endclass
  class comp;
    extern function new();
    extern task run();
  endclass
  function comp::new();
    res#(it_t, bt_t) tmp;
  endfunction
  task comp::run();
    begin
      res#(bt_t) loc;
    end
  endtask
endpackage
package cp;
  import up::*;
  int k;
endpackage
interface bfm (input logic clk);
  import cp::*;
  logic d;
  always @(posedge clk) d <= ~d;
endinterface
module sub (input logic clk);
  import cp::*;
  import up::bt_t;
  bt_t x;
  always @(posedge clk) x <= x + 8'd1;
endmodule
module top;
  import cp::*;
  logic clk;
  bfm b1 (clk);
  bfm b2 (clk);
  sub s1 (clk);
  sub s2 (clk);
  up::comp c;
  initial begin
    c = new;
    c.run();
    $display(k);
  end
endmodule

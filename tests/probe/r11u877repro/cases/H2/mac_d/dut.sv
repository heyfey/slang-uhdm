`define IDX 1
module sub;
  logic s;
endmodule

module top;
  sub u[3:0] ();
  initial begin
    $display(u[`IDX].s);
  end
endmodule

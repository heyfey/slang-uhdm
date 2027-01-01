`define IDX 1
module sub;
  logic s;
endmodule

module top;
  logic b;
  sub u[3:0] ();
  initial begin
    b = u[`IDX + 1].s;
  end
endmodule

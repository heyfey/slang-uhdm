package p;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } t;
  parameter bit [1:0] S = 0;
  parameter t R = '{sel: 2'd0, addr: 4'd3};
endpackage
module cfg import p::*; (output logic o);
  if (R.sel == 2'd0) begin : g
    assign o = 1'b1;
  end else begin : h
    assign o = 1'b0;
  end
endmodule
module dut(output logic [1:0] o);
  cfg u0 (.o(o[0]));
  cfg u1 (.o(o[1]));
endmodule

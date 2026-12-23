package p;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } t;
  parameter bit [1:0] S = 0;
  parameter A = 4'd3;
  parameter t R = '{sel: S, addr: A};
endpackage
module cfg import p::*; (input logic [5:0] i, output logic [2:0] o);
  if (R.sel == 2'd0) begin : g
    assign o[0] = 1'b1;
  end else begin : h
    assign o[0] = 1'b0;
  end
  assign o[1] = i == R;
  assign o[2] = i[3:0] == R.addr;
endmodule
module wrap(input logic [5:0] i, output logic [2:0] o);
  cfg c (.i(i), .o(o));
endmodule
module dut import p::*; (input logic [5:0] i, output logic [2:0] o [5], output logic t0);
  cfg u0 (.i(i), .o(o[0]));
  cfg u1 (.i(i), .o(o[1]));
  wrap w (.i(i), .o(o[2]));
  for (genvar k = 0; k < 2; k++) begin : gk
    cfg u (.i(i), .o(o[3 + k]));
  end
  if (R.sel == 2'd0) begin : gt
    assign t0 = i == R;
  end
endmodule

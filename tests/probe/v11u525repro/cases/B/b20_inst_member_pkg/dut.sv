package p;
  typedef struct packed { logic [3:0] f; logic g; } t;
endpackage
module sub (input logic a, output logic y);
  assign y = a;
endmodule
module dut(input logic [4:0] x, output logic [1:0] y);
  for (genvar i = 0; i < 2; i++) begin : gb
    p::t r;
    assign r = x;
    sub u (.a(r.f[i]), .y(y[i]));
  end
endmodule

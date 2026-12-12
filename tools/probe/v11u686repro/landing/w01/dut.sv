package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
endpackage
module dut #(parameter type entry_t = ap::entry_t,
  parameter type bundle_t = struct packed { logic [7:0] hdr; entry_t e; })
  (input logic clk, input bundle_t pin, input logic [11:0] f, output bundle_t pout, output logic [3:0] o);
  bundle_t b;
  bundle_t r;
  bundle_t arr [2];
  wire bundle_t w;
  function automatic logic pick(input bundle_t x);
    return x.e.v;
  endfunction
  always_ff @(posedge clk) r <= pin;
  assign w = f;
  assign pout = r;
  assign arr[0] = pin;
  if (1) begin : g
    bundle_t gs;
    assign gs.hdr = f[7:0];
    assign o[3] = gs.e.v;
  end
  for (genvar k = 0; k < 2; k++) begin : gk
    bundle_t ks;
  end
  assign o[2:0] = {b.e.v, pick(w), arr[1].e.v ^ gk[0].ks.e.v};
endmodule
module top(input logic clk, input logic [11:0] a, output logic [11:0] x, output logic [3:0] o0,
           output logic [11:0] y, output logic [3:0] o1);
  dut u0(.clk(clk), .pin(a), .f(a), .pout(x), .o(o0));
  dut u1(.clk(clk), .pin(~a), .f(a), .pout(y), .o(o1));
endmodule

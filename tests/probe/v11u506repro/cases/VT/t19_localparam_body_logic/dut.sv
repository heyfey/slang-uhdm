// v11u506 VT/t19_localparam_body_logic: attack grid of pass 506 (localparam logic [7:0] in body).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut (input logic [15:0] a, output logic [15:0] o);
  localparam logic [7:0] W = 8'd6;
  assign o = W'(a);
endmodule

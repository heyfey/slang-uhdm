module top (input logic [7:0] m, output logic [7:0] o);
  localparam W = 1;
  localparam E = 2;
  for (genvar i = 0; i < 1; i++) begin : g
    for (genvar j = 0; j < 1; j++) begin : h
      assign o[E:W] = m[2:1];
    end
  end
endmodule

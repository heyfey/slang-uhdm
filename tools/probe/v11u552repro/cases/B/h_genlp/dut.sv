module l0 #(parameter P0 = 0) (output logic [31:0] o); assign o = P0; endmodule
module top(output logic [31:0] o);
  for (genvar k = 0; k < 1; k++) begin : g
    localparam bit [19:0] GL = 'hF00F0;
    l0 #(.P0(GL)) u(.o(o));
  end
endmodule

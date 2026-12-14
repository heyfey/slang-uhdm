module leaf #(parameter logic [3:0][1:0] P = '0) (output logic [7:0] o);
  assign o = P;
endmodule
module top (output logic [7:0] o [3]);
  localparam logic [3:0][1:0] T = {4'ha, 4'h5};
  for (genvar i = 0; i < 3; i++) begin : g
    leaf #(.P(T)) u (.o(o[i]));
  end
endmodule

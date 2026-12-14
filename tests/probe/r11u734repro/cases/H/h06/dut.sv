module csr #(parameter int unsigned Width = 32, parameter bit [Width-1:0] RV = '0) (output logic [Width-1:0] o);
  assign o = RV;
endmodule
module top (output logic [7:0] o);
  localparam logic [3:0] K = 4'h3;
  csr #(.Width(8), .RV({K[3:0], 4'h5})) u(.o);
endmodule

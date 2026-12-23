module csr #(parameter int unsigned Width = 32, parameter bit [Width-1:0] RV = '0) (output logic [Width-1:0] o);
  assign o = RV;
endmodule
module top (output logic [3:0] o);
  localparam logic [1:0][1:0] R = {2'b01, 2'b10};
  csr #(.Width(4), .RV({R})) u(.o);
endmodule

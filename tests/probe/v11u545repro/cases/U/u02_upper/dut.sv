module top (output logic [7:0] o, output logic [3:0] p);
  localparam logic [7:0] T [2] = '{8'HF_F, 8'H0a};
  localparam logic [3:0] B [2] = '{4'B1010, 4'b01_01};
  assign o = T[0];
  assign p = B[1];
endmodule

module top #(parameter logic [7:0] T [3] = '{8'h11, 8'b1010_1010, 8'd9}) (output logic [7:0] o, output logic [7:0] p);
  assign o = T[1];
  assign p = T[2];
endmodule

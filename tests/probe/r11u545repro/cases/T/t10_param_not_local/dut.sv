module top #(parameter logic [7:0] T [2] = '{8'hA5, 8'h3C}) (output logic [7:0] o);
  assign o = T[1];
endmodule

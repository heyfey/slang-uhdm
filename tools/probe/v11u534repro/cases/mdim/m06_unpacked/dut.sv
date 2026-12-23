module top #(parameter logic [1:0][3:0] A [2] = '{8'h12, 8'h34},
             parameter logic [1:0][3:0] B [2] = A) (output logic o);
  assign o = 1'b0;
endmodule

module top #(parameter logic [1:0][1:0][1:0] A = {8'hA5},
             parameter logic [1:0][1:0][1:0] B = A) (output logic o);
  assign o = B[0][0][0];
endmodule

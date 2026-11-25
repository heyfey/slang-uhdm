module top #(parameter logic [3:0][1:0] A = {4'h3, 4'hC},
             parameter logic [3:0][1:0] B = A) (output logic [7:0] o);
  assign o = B;
endmodule

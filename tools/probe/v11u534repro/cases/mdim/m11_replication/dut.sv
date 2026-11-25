module top #(parameter logic [3:0][1:0] A = {2{4'h3}},
             parameter logic [3:0][1:0] B = A) (output logic o);
  assign o = 1'b0;
endmodule

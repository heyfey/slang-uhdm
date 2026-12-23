module top #(parameter logic V = 1'b1) (output logic [71:0] a);
  assign a = '{default: V};
endmodule

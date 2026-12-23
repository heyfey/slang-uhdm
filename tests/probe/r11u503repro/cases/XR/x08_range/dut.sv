module top #(parameter int A = 6)(output logic [(A ^ 2)-1:0] o);
  assign o = '1;
endmodule

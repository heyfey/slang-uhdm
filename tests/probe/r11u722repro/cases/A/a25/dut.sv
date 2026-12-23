package pk;
  parameter logic [3:0][1:0] T = {8'ha5};
endpackage
module m #(parameter logic [3:0][1:0] SP = '0) (output logic [7:0] o);
  if (SP[0] == 1'b1) begin : g
    assign o = SP;
  end
endmodule
module dut import pk::*; (output logic [7:0] o);
  m #(.SP(T)) u (.o(o));
endmodule

// no initializer, packed vector, continuous read
logic [7:0] data;
module top(output logic [7:0] o);
  assign o = data;
endmodule

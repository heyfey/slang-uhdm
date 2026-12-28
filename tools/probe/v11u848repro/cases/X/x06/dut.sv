// v848 grid X: a value no 64-bit signed integer holds, where the exporter reads numbers from text
module top(output logic [64:0] o);
  assign o = {65{1'b1}};
endmodule

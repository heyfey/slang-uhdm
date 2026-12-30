module pd #(
  parameter logic [15:0] Id = 16'h 4001
) (output logic [15:0] o);
  assign o = Id;
endmodule
module top (output logic [15:0] o);
  pd #(.Id(16'h 4001)) u(.o(o));
endmodule

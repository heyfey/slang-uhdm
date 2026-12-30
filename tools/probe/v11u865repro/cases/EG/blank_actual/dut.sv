module pd #(
  parameter logic [15:0] Id = 16'h 4001,
  parameter logic [7:0] Rv = 8'h 01
) (output logic [15:0] o);
  assign o = Id + Rv;
endmodule
module top #(
  parameter logic [15:0] Id = 16'h 4001,
  parameter logic [7:0] Rv = 8'h 01
) (output logic [15:0] o);
  pd #(.Id(Id), .Rv(Rv)) u(.o(o));
endmodule

interface bus(input logic c);
  logic v;
endinterface
module dut(input logic c, output logic o);
  parameter Q = 2;
  if (Q == 1) begin
    assign o = c;
  end else if (Q == 2) begin
    bus bi(.c(c));
    assign o = bi.v;
  end
endmodule

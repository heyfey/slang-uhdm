interface ifc(input logic [7:0] d);
  logic [2:0] r;
  initial begin
    logic [2:0] e;
    r = 3'b0;
    begin
      e[0] = d[1];
      while (e != r) r = r + 1;
    end
  end
endinterface
module dut(input logic [7:0] d, output logic [2:0] o);
  ifc i(d);
  assign o = i.r;
endmodule

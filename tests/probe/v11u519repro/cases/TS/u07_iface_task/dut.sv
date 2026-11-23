interface ifc;
  logic [7:0] d;
  task automatic put;
    input unsigned [7:0] a;
    d = a;
  endtask
endinterface
module dut(input logic [7:0] x, output logic [7:0] id);
  ifc i();
  always_comb begin
    i.put(x);
  end
  assign id = i.d;
endmodule

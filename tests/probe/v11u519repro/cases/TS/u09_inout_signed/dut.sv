module dut(input logic [7:0] x, output logic [7:0] id);
  task automatic t;
    inout signed [7:0] a;
    a = a + 1;
  endtask
  logic [7:0] v;
  always_comb begin
    v = x;
    t(v);
    id = v;
  end
endmodule

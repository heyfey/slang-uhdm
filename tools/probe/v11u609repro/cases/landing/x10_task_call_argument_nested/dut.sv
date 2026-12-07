module dut (input logic [7:0] d, output logic [2:0] o);
  logic [2:0] q;
  task automatic put(input logic [2:0] a);
    q = a;
  endtask
  task automatic run(input logic [7:0] v);
    logic [2:0] e;
    e = 3'b0;
    if (v[7]) begin
      e[0] = v[1];
      put(e);
    end
  endtask
  always_comb begin
    q = 3'b0;
    run(d);
  end
  assign o = q;
endmodule

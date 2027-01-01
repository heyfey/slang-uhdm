// landing 884 z01: members of bare, labeled and named generate blocks
interface bus_if; logic val; logic [3:0] d; endinterface
module dut (input a, output b, output c, output d);
  generate
    begin
      bus_if bi ();
      assign bi.val = a;
      wire w0 = a;
    end
    begin : named
      wire w1 = a;
      assign b = w1;
    end
    begin : outer
      reg r;
      always @* r = a;
      assign c = r;
    end
  endgenerate
  if (1) begin
    wire w2 = a;
    assign d = w2;
  end
endmodule

module dut(input logic [7:0] d, output logic [2:0] o);
  logic [2:0] oo;
  task automatic s(output logic b);
    b = 1'b1;
  endtask
  task automatic t(input logic [7:0] v, output logic [2:0] r);
    logic [2:0] e;
    r = 3'b0;
    begin
      fork
        begin e[0] = v[1]; if (e != '0) r = 3'b1; end
      join
    end
  endtask
  initial t(d, oo);
  assign o = oo;
endmodule

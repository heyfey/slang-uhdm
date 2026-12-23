module dut (input logic a, input logic en, output logic [7:0] y);
  task automatic drive(input logic bit0, input logic go, output logic [7:0] o);
    o = 8'h0;
    if (go) begin
      o[0] = bit0;
      if (o == 8'h1) o = 8'hff;
    end
  endtask
  always_comb drive(a, en, y);
endmodule

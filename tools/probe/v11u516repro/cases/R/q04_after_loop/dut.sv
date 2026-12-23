module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] m);
    for (int i = 0; i < 2; i++) begin
      if (m[i]) return 8'h3;
    end
    return '0;
  endfunction
  assign y = f(8'h4);
endmodule

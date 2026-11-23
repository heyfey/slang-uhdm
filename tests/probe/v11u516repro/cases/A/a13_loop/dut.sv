module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] m);
    logic [7:0] r;
    r = 0;
    for (int i = 0; i < 4; i++) begin
      r = '1;
    end
    r = r & m;
    return r;
  endfunction
  assign y = f(8'h5);
endmodule

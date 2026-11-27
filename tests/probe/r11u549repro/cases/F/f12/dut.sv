// if arm with a runtime condition, else arm too
module dut(input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] i);
    logic [7:0] b;
    if (i[0]) b = '1;
    else b = '0;
    return b;
  endfunction
  assign y = f(s);
endmodule

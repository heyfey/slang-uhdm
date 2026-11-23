module dut #(parameter type T = logic [7:0])(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] m);
    T r = '1;
    r = r & m;
    return r;
  endfunction
  assign y = f(8'h5);
endmodule

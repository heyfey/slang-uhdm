module dut(input logic [3:0] a, output logic [3:0] y);
  let twice(x) = x + x;
  function automatic logic [3:0] f(input logic [3:0] v);
    return v ^ 4'h5;
  endfunction
  assign y = f(twice(a)) | 4'h1;
endmodule

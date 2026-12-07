module dut (input logic [7:0] d, output logic [7:0] o);
  typedef logic [7:0] vec_t [2];
  function automatic logic [7:0] sum(input vec_t a);
    return a[0] + a[1];
  endfunction
  function automatic logic [7:0] f(input logic [7:0] v);
    vec_t arr;
    logic [7:0] r;
    arr[0] = v;
    arr[1] = 8'h1;
    r = sum(arr);
    return r;
  endfunction
  assign o = f(d);
endmodule

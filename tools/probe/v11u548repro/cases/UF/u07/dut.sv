typedef logic [3:0] n_t;
function automatic n_t f1(input n_t arr [2]);
  return arr[0] ^ arr[1];
endfunction
module dut(input logic [7:0] x, output logic [3:0] f);
  n_t a [2];
  always_comb begin
    a[0] = x[3:0]; a[1] = x[7:4];
    f = f1(a);
  end
endmodule

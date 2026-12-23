typedef union packed { logic [7:0] d; logic [7:0] e; } u_t;
function automatic logic [7:0] f1(input u_t arr [2][3]);
  return arr[1][2].d;
endfunction
module dut(input logic [7:0] x, output logic [7:0] f);
  u_t a [2][3];
  always_comb begin
    a = '{default: x};
    f = f1(a);
  end
endmodule

// pass 573 verifier grid l01: the call's actual is a parameter golden keeps as a call
module dut (output logic [31:0] o);
  function automatic bit [3:0][7:0] g(int n);
    bit [3:0][7:0] list;
    int k;
    list = '0;
    k = 0;
    while (k < n) begin
      list[k] = 8'(k + 1);
      k += 1;
    end
    return list;
  endfunction
  function automatic int f(bit [3:0][7:0] a);
    int acc;
    acc = 0;
    for (int i = 0; i < 4; ++i) acc += ((a[i] != 0) ? 1 : 0);
    return acc;
  endfunction
  localparam bit [3:0][7:0] SUB = g(2);
  localparam int P = f(SUB);
  logic [P-1:0] v;
endmodule

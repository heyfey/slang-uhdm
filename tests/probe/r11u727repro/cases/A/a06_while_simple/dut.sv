module dut (output logic [15:0] s0);
  localparam int N = 5;
  function automatic bit [N-1:0][15:0] f(int n);
    bit [N-1:0][15:0] list;
    int list_index;
    bit [15:0] current_n;
    bit [15:0] half_n;
    list = '0; list_index = 0; current_n = 16'(n);
    while (current_n > 0) begin
      list[list_index] = 1;
      current_n  -= 1;
      list_index += 1;
    end
    return list;
  endfunction
  localparam bit [N-1:0][15:0] SUB = f(N);
  assign s0 = SUB[0];
endmodule

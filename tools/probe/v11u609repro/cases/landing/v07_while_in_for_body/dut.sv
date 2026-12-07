module dut (input logic [7:0] d, output logic [3:0] o);
  function automatic logic [3:0] f(input logic [7:0] v);
    logic [3:0] cnt;
    logic [3:0] acc;
    acc = 4'h0;
    cnt = 4'h0;
    cnt[0] = v[0];
    for (int i = 0; i < 2; i++) begin
      while (cnt < 4'h3) begin
        cnt = cnt + 4'h1;
        acc = acc + 4'h1;
      end
    end
    return acc;
  endfunction
  assign o = f(d);
endmodule

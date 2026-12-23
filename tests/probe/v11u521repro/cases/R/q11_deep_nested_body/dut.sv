module dut(output [31:0] y);
  function automatic integer h(input integer n);
    integer t, i;
    t = 0;
    for (i = 0; i < 1; i = i + 1) begin
      case (n)
        0: t = 1;
        default: begin
          if (n > 0) begin
            t = h(n - 1) + 1;
          end
        end
      endcase
    end
    return t;
  endfunction
  assign y = h(1000);
endmodule

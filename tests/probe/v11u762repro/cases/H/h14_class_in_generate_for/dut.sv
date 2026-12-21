module top;
  for (genvar g = 0; g < 3; g++) begin : gl
    class grid;
      int n[4];
      int total;
      function void sum();
        foreach (n[i]) begin
          foreach (n[i]) begin
            total += n[i];
          end
        end
      endfunction
    endclass
    grid h;
    initial h = new;
  end
endmodule

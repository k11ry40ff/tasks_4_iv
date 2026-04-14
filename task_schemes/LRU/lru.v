module lru #(
    parameter WAY_NUM = 4,
    parameter WIDTH = WAY_NUM * WAY_NUM
)(
    input  [WAY_NUM-1:0] access_i,
    input  [WIDTH-1:0]   state_i,
    output logic [WIDTH-1:0] state_o,
    output logic [WAY_NUM-1:0] victim_o
);

logic [WAY_NUM-1:0] matrix [WAY_NUM-1:0];
logic [WAY_NUM-1:0] matrix_upd [WAY_NUM-1:0];

always @(*) begin
    logic cnt;

    for (int i = 0; i < WAY_NUM; i++) begin
        for (int j = 0; j < WAY_NUM; j++) begin
            matrix[i][j] = state_i[i*WAY_NUM + j];
        end
    end

    for (int i = 0; i < WAY_NUM; i++) begin
        for (int j = 0; j < WAY_NUM; j++) begin
            if (i == j) begin
                matrix_upd[i][j] = 0;
            end else if (access_i[i] == 1) begin
                matrix_upd[i][j] = 1;

            end else if (access_i[j] == 1) begin
                matrix_upd[i][j] = 0;
            end else begin
                matrix_upd[i][j] = matrix[i][j];
            end
        end
    end

    cnt = 0;
    victim_o = 0;

    for (int i = 0; i < WAY_NUM; i++) begin
        if (!cnt && ~(|matrix_upd[i])) begin
            victim_o[i] = 1;
            cnt = 1;    
        end else begin
            victim_o[i] = 0;
        end
    end

    for (int i = 0; i < WAY_NUM; i++) begin
        for (int j = 0; j < WAY_NUM; j++) begin
            state_o[i*WAY_NUM + j] = matrix_upd[i][j];
        end
    end
end

endmodule
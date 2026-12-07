package com.ai.langgraph.config;

import com.ai.langgraph.service.langchain.DeployLLMService;
import dev.langchain4j.mcp.McpToolProvider;
import dev.langchain4j.mcp.client.DefaultMcpClient;
import dev.langchain4j.mcp.client.transport.http.StreamableHttpMcpTransport;
import dev.langchain4j.mcp.client.transport.stdio.StdioMcpTransport;
import dev.langchain4j.model.chat.ChatModel;
import dev.langchain4j.service.AiServices;
import dev.langchain4j.service.tool.ToolProvider;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.List;

@Configuration
public class LLMBeanConfig {


    /**
     * mcp Bean 定义
     * @return
     */
    @Bean(name = "mcpCodeReviewToolProvider")
    public McpToolProvider mcpCodeReviewToolProvider(){
        // 1.1 配置 MCP 传输层 (Transport) (Streamable Http)
        StreamableHttpMcpTransport httpMcpTransport = StreamableHttpMcpTransport.builder()
                .url("http://127.0.0.1:8080/mcp/build")
                .logRequests(true)
                .logResponses(true)
                .build();

        // 1.2 配置MCP 传输层 (Transport) (stdio)
        StdioMcpTransport stdioMcpTransport = StdioMcpTransport.builder()
                .command(List.of("D:/development_tool/jdk-21/bin/java.exe","-jar","E:/MCP/build-project-1.0.0.jar","--spring.profiles.active=stdio"))
                .logEvents(true)
                .build();


        // 2.创建 MCP 客户端 (McpClient)
        DefaultMcpClient mcpClient = new DefaultMcpClient.Builder()
                .transport(stdioMcpTransport)
                .key("local-http-build-mcp")
                .build();

        // 3. 创建工具提供者
        return McpToolProvider.builder().mcpClients(mcpClient).build();
    }


    /**
     * Ai Service Bean 定义
     * @param deepseek 模型
     * @param mcpCodeReviewToolProvider mcp tool
     * @return
     */
    @Bean
    public DeployLLMService deployLLMService(@Qualifier("deepseek") ChatModel deepseek,
                                             @Qualifier("mcpCodeReviewToolProvider") McpToolProvider mcpCodeReviewToolProvider){
        return AiServices.builder(DeployLLMService.class)
                .chatModel(deepseek)
                .toolProvider(mcpCodeReviewToolProvider)
                .build();
    }


}

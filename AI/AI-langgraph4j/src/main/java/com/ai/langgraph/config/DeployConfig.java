package com.ai.langgraph.config;

/**
 * 部署配置：服务器、数据库、LLM 等连接信息。
 * 通过配置文件 application.json 或环境变量注入。
 */
public record DeployConfig(
        // SSH 服务器配置
        String serverHost,
        int serverPort,
        String serverUser,
        String serverPassword,   // 或私钥路径
        String serverKeyPath,    // 私钥路径（可选，优先于密码）
        String remoteBaseDir    // 服务器上的部署根目录，如 /opt/apps
) {
    public static DeployConfig fromEnv() {
        return new DeployConfig(
                env("DEPLOY_SERVER_HOST", "localhost"),
                Integer.parseInt(env("DEPLOY_SERVER_PORT", "22")),
                env("DEPLOY_SERVER_USER", "debian"),
                env("DEPLOY_SERVER_PASSWORD", "debian"),
                env("DEPLOY_SERVER_KEY", ""),
                env("DEPLOY_REMOTE_DIR", "/home/debian/data/java")
        );
    }

    private static String env(String key, String def) {
        String v = System.getenv(key);
        return (v == null || v.isBlank()) ? def : v;
    }
}
